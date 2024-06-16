From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: remove rocblas override
Date: Sun, 16 Jun 2024 13:44:50 +0000
Message-ID: <320202.c2171657711@nixpkgs.nixlore.dev>
In-Reply-To: <320202@nixpkgs.nixlore.dev>
References: <320202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320202#issuecomment-2171657711
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, are you aware that the ollama-rocm build is currently failing because of the rocblas override

No, I was not aware of this, thank you for telling me. I had just now tested ollama-rocm and was confused as to why rocblas wasn't cached and was being built locally. Now I understand why.

Do you know of any way to increase hydra's build limits?
