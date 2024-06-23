From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates, python 3.12 as default - 2024-06-19
Date: Sun, 23 Jun 2024 12:12:10 +0000
Message-ID: <320924.c2184964684@nixpkgs.nixlore.dev>
In-Reply-To: <320924@nixpkgs.nixlore.dev>
References: <320924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320924#issuecomment-2184964684
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and squashed. 

Based on evaluation 295:
- 874 new failing builds compared to master for the same jobset.
- 412 come from arrow-cpp/nodejs/ffmpeg-full
- 462 are ours.
