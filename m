From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] niri: 25.01 -> 25.02
Date: Tue, 25 Feb 2025 01:53:47 +0000
Message-ID: <384921.c2680166557@nixpkgs.nixlore.dev>
In-Reply-To: <384921@nixpkgs.nixlore.dev>
References: <384921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384921#issuecomment-2680166557
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re; cherry-pick check failure

> Difference between cc5eed6fdf32fd9f527957bec80b6bae683572ad and original 92a55af5c56ef5d5ce31ad9c2a75e79fab4a1f88 may warrant inspection.

this difference is because https://github.com/NixOS/nixpkgs/pull/382550 is missing on 24.11, so i've only picked out the part that works on 24.11, and renamed the commit accordingly.
