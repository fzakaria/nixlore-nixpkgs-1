From: "simon-bueler" <simon-bueler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Fri, 08 Nov 2024 12:27:07 +0000
Message-ID: <347222.c2464638393@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2464638393
X-GitHub-Login: simon-bueler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on the OOM build issue:
I upgraded my memory to 64GB and build ran without issues (build was with zen-browser-1.0.1-a.13 version of repo) and took ~45min. So the threads to memory ratio should be around 1 thread to 2GB memory to be safe (less can work but not sure). gkrust alone consumed arount 12GB memory during build, whereas other packages maxed around 6GB and most packages stayed below 800MB.
