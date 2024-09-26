From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Thu, 26 Sep 2024 12:54:13 +0000
Message-ID: <339059.c2376873211@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#issuecomment-2376873211
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should make a module with `programs.ente-auth.enable` option that does `environment.systemPackages = [ ente-auth xdg-user-dirs ];` and `services.gnome.gnome-keyring.enable = true;`.

Not sure if that's a good idea since it'll restrict it to one particular provider, which is also the most intrusive (requires PAM integration). I think that we just need upstream to emit a clearer error message here.
