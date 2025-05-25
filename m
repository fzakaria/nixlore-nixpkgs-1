From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Sun, 25 May 2025 09:43:43 +0000
Message-ID: <410674.c2907722905@nixpkgs.nixlore.dev>
In-Reply-To: <410674@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#issuecomment-2907722905
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something about missing libclang, I think it needs `rustPlatform.bindgenHook` in `nativeBuildInputs`.

Logs:
[uutils-coreutils-x86_64-linux.log](https://github.com/user-attachments/files/20430238/uutils-coreutils-x86_64-linux.log)


Update: That works, but then it fails because of missing selinux
