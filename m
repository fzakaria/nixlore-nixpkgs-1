From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 30 Jun 2025 06:16:59 +0000
Message-ID: <409797.c3017933550@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3017933550
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the ones who are interested: i made the necessary adjustments and implemented pURL as well.

https://github.com/NixOS/nixpkgs/pull/421125/commits/66351f33b923011c8c3bb9d32d50de8d09e8e038

* usage of lists as requested above
* match special cases like bash "5.2p37" (there are some components with this pattern ATM)
* usage of "*" for empty fields, in order to upload CPE for search
* added release notes (since this is a notable change which may require maintainers action)

![image](https://github.com/user-attachments/assets/5fff9e07-3b2f-4e31-b06f-40af1acf41ef)

https://github.com/NixOS/nixpkgs/pull/421125
