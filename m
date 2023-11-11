From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-tools missing dependency (fuser)
Date: Sat, 11 Nov 2023 09:41:17 +0000
Message-ID: <266824.c1806766104@nixpkgs.nixlore.dev>
In-Reply-To: <266824@nixpkgs.nixlore.dev>
References: <266824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266824#issuecomment-1806766104
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: fuser is part of psmisc and installing it solved this issue. 
Please add **psmisc** to alsa-tools as dependency.
