From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron_{33,34}: fix build by adding patch to use adler2 lib
Date: Sun, 06 Apr 2025 20:54:57 +0000
Message-ID: <396606.c2781661053@nixpkgs.nixlore.dev>
In-Reply-To: <396606@nixpkgs.nixlore.dev>
References: <396606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396606#issuecomment-2781661053
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this patch belongs in the chromium generic builder because it's not an electron-specific patch: if we wanted to build an slightly older chromium, we'd need this patch in the generic builder.
Though I understand that also having to deal with electron is annoying.

---
Btw, is my understanding correct, that there's only one version of normal chromium in the repo at one time, but the generic builder has a lot of optional logic currently only utilized by electron, because it's the only thing using older versions than the normal chromium package?
