From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warp-taskbar crashes because GTK or does not find its files.
Date: Fri, 23 Aug 2024 11:30:11 +0000
Message-ID: <336280.c2306896646@nixpkgs.nixlore.dev>
In-Reply-To: <336280@nixpkgs.nixlore.dev>
References: <336280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336280#issuecomment-2306896646
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable the AppIndicator Support extension? The registration issue seems to be related to not having configured a default browser somehow. At least both of those work for me without issue, I haven't done anything special. I was under the assumption that you were using a more bare-bones wm based on the Couldn't register callback error above. Anyways, I'm going to close this as desktop configuration support kinda falls outside of the cloudflare-warp package.

This opens a browser just fine for me:

![image](https://github.com/user-attachments/assets/ce4ae919-4c01-4923-99b2-1aa5e15cfa43)
