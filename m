From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelorama: 0.11.4 -> 1.0.1
Date: Sun, 11 Aug 2024 17:20:17 +0000
Message-ID: <330914.c2282830028@nixpkgs.nixlore.dev>
In-Reply-To: <330914@nixpkgs.nixlore.dev>
References: <330914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330914#issuecomment-2282830028
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if you had seen it but there are a lot of errors in the application logs.

Oh, I did not notice. I'm surprised the build doesn't return a non-zero exit code in that case.
Anyway, the build errors occur with and without `fetchSubmodules = true`.

I haven't noticed any lacking or broken functionality in the UI yet and I just tried a few more dialogs, etc.
