From: "jacmart" <jacmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synology-drive-client: invalid username/password or insufficient user privilege
Date: Sat, 23 Mar 2024 10:27:30 +0000
Message-ID: <282311.c2016441427@nixpkgs.nixlore.dev>
In-Reply-To: <282311@nixpkgs.nixlore.dev>
References: <282311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282311#issuecomment-2016441427
X-GitHub-Login: jacmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I struggled with this issue quite some time until I found out the structure of the password seemed to be the culprit. It seems that Synology drive does not allow the same level of complexity as in the user credentials sometimes defined. Simplifying the characters set in the user pw did the trick for me.
