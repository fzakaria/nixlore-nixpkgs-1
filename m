From: "HuzaifaTP" <HuzaifaTP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.rocblas
Date: Tue, 28 Jan 2025 15:02:02 +0000
Message-ID: <376930.c2619256994@nixpkgs.nixlore.dev>
In-Reply-To: <376930@nixpkgs.nixlore.dev>
References: <376930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376930#issuecomment-2619256994
X-GitHub-Login: HuzaifaTP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig  will give it a shot, meanwhile I noticed that im unable to load 18gb llm model on my gpu with 20gb of vram anymore after I reverted to stable channel. Previously i was able to do so on the unstable channel before this issue arose. Could it be related to this latest rocblas not building ?
