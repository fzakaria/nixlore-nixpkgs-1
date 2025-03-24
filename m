From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: package failing with GCC 14
Date: Mon, 24 Mar 2025 09:58:01 +0000
Message-ID: <388196.c2747532871@nixpkgs.nixlore.dev>
In-Reply-To: <388196@nixpkgs.nixlore.dev>
References: <388196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388196#issuecomment-2747532871
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your effort @drawbu.

For packages that might be too complex to patch, it might indeed be better to explicitly remove the warnings causing the compilation to fail.

I believe we shouldn't pin GCC version unless it is absolutely necessary, since it will only make maintaining the package harder later on. It is also a good time to consider removing packages no longer maintained. Remaining entries have been failing for a bit of time, some without any notice
