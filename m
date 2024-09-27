From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Fri, 27 Sep 2024 12:34:52 +0000
Message-ID: <339059.c2379171252@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#issuecomment-2379171252
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if that's a good idea since it'll restrict it to one particular provider, which is also the most intrusive (requires PAM integration). I think that we just need upstream to emit a clearer error message here.

Yeah, a module for this can be intrusive and overkill, what about mentioning it in `meta.longDescription` or somewhere else?
