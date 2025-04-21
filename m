From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: init at 6.2.2
Date: Mon, 21 Apr 2025 23:01:43 +0000
Message-ID: <400403.c2819668663@nixpkgs.nixlore.dev>
In-Reply-To: <400403@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403#issuecomment-2819668663
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have boot.tmp.useTmpfs set to true, so that must be it. Still, unlinking the folder should ideally be done by the compiled application, not by shelling out to `rm`.
