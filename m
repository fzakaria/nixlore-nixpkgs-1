From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Fri, 27 Jun 2025 09:34:17 +0000
Message-ID: <413207.c3012357585@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-3012357585
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Daholli I think `nix-ld` was the culprit for this package to work... I just completely disabled it and it stopped working on my machine too! I guess I need to find a better solution or pack it up in an FHS environment, but that is only supported for Darwin machines... But then again, Darwin machines should also have the needed libraries!
