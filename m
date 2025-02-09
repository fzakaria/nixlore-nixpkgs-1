From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containeryard: init at 0.3.12
Date: Sun, 09 Feb 2025 18:10:03 +0000
Message-ID: <371544.c2646444619@nixpkgs.nixlore.dev>
In-Reply-To: <371544@nixpkgs.nixlore.dev>
References: <371544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371544#issuecomment-2646444619
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is best practice to upload the `Cargo.lock` file upstream so that there is a fixed reference point, that is easier since you're the maintainer upstream. Doing that also mean you can shift to using `useFetchCargoVendor` and `cargoHash` removing the need to commit a whole `Cargo.lock` file.
