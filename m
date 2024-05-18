From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: replace propagated ps input with abspath patch
Date: Sat, 18 May 2024 18:41:01 +0000
Message-ID: <311763.c2118934747@nixpkgs.nixlore.dev>
In-Reply-To: <311763@nixpkgs.nixlore.dev>
References: <311763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311763#issuecomment-2118934747
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh never mind. It looks like that triggers infinite recursion on linux.
