From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: use callPackages
Date: Sat, 17 Feb 2024 17:27:00 +0000
Message-ID: <289260.c1950262756@nixpkgs.nixlore.dev>
In-Reply-To: <289260@nixpkgs.nixlore.dev>
References: <289260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289260#issuecomment-1950262756
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is that you'd no longer be able to set the flags or override inputs. That's not acceptable.
