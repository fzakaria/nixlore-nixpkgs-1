From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Fri, 06 Sep 2024 14:07:48 +0000
Message-ID: <340088.c2334140106@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#issuecomment-2334140106
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aws-sdk-cpp is a dependency of Nix. Marking it brokens means that Nix won’t be available on x86_64-darwin.

Marking packages broke should be a last resort. It’s better to fix them if possible.
