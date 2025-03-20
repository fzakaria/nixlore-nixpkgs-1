From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.47.5 -> 2.4.0
Date: Thu, 20 Mar 2025 20:53:08 +0000
Message-ID: <390165.c2741635800@nixpkgs.nixlore.dev>
In-Reply-To: <390165@nixpkgs.nixlore.dev>
References: <390165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390165#issuecomment-2741635800
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently running an instance of `netdataCloud` and some without UI. I can connect to the web dashboard without using <https://app.netdata.cloud>. My parent node (UI) is using a claim token so not sure you can conect without it.

![image](https://github.com/user-attachments/assets/11bfa944-fe0f-4007-8c02-50bf6eb8c7bd)

I don't see a way we can use the `v1` dashboard with the `v2` backend since the API is unsupported. I would run the version `v1.47.5` fi you don't want the new cloud features.
