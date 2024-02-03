From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 17:54:54 +0000
Message-ID: <285089.rc1477105629@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.474e7e704012@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.474e7e704012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477105629
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -184,17 +197,56 @@ pub fn check_values(
> [...]
> +                                                Success(Loose(call_package_argument_info))
> +                                            }
> +                                        } else {
> +                                            Success(Loose(call_package_argument_info))
> +                                        }
> +                                    },
> +                                },
> +                        },

The indentation levels and complexity of checks in this function are starting to get quite hard to understand.
