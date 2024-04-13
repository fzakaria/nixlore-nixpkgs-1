From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Sat, 13 Apr 2024 10:50:42 +0000
Message-ID: <303764.c2053609671@nixpkgs.nixlore.dev>
In-Reply-To: <303764@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#issuecomment-2053609671
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using rust for such a simple comparison is overkill. We can easily check this in 5 lines of bash if the kernel booted is different from the latest generation.

Why I wrote it in Rust: "When all you have is a hammer, everything looks like a nail" :)

I did think of using Bash but when releasing it to others, thought of using Rust because people might want to check for other pieces of software that are critical [to them] (ssh). And Rust, though over-engineered for this simple problem, might end up being a good-enough bet over Bash.

I'm open to further discussion if you think otherwise.

> Also systemd could also be re-execed.

This is less for "you absolutely must reboot" and more like "hey, this updated, might wanna reboot when you get free".
