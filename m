From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure. Getting error "The top-level plasma-workspace alias has been removed." but I can't trace back the reason
Date: Wed, 05 Mar 2025 14:43:53 +0000
Message-ID: <387306.c2701148030@nixpkgs.nixlore.dev>
In-Reply-To: <387306@nixpkgs.nixlore.dev>
References: <387306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387306#issuecomment-2701148030
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try updating your flake inputs. If that doesn't work, remove inputs until you find the culprit
