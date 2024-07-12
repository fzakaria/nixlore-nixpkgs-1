From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j4-dmenu-desktop: unstable-2023-09-12 -> r3.2
Date: Fri, 12 Jul 2024 11:43:25 +0000
Message-ID: <319066.c2225410208@nixpkgs.nixlore.dev>
In-Reply-To: <319066@nixpkgs.nixlore.dev>
References: <319066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319066#issuecomment-2225410208
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR also solves the [memory hogging/leak problem](https://github.com/enkore/j4-dmenu-desktop/issues/135) of j4. I observe increasing RAM usage over time. j4 process left in the background after a program is launched. This is after 6 hours, 1.3 GB of RAM usage. It also uses a constant but low amount of CPU.

![image](https://github.com/user-attachments/assets/8ccd4b6a-e76b-4c84-8094-63a7da6feaaf)
