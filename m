From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Tue, 19 Nov 2024 05:41:32 +0000
Message-ID: <356385.c2484753957@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2484753957
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt hypervisor and mullvad is failing to be built in nixpkgs-review (ran after garbage collecting) due to maximum no of retries hit (not because of a hash error)

https://termbin.com/3mz8

While Hydra and Ofborg may not necessarily hit the limit (due to low amount of cores and threads per job), running mass rebuilds in nixpkgs-review will be a pain with this

![image](https://github.com/user-attachments/assets/e12eecf5-589f-46d0-8ef3-cb4e57b65779)
