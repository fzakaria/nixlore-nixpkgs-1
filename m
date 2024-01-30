From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Tue, 30 Jan 2024 14:30:40 +0000
Message-ID: <278374.c1916999830@nixpkgs.nixlore.dev>
In-Reply-To: <278374@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#issuecomment-1916999830
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lomiri.lomiri-ui-toolkit` needs a custom patch to support https://github.com/NixOS/nixpkgs/pull/281486 (prolly just duplicate https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/28178b0be8fc2c66934da155dee1c6238ecc98c0/src/LomiriToolkit/uctheme.cpp#L183-188 for the new variables), theme loading is currently broken:
![image](https://github.com/NixOS/nixpkgs/assets/23431373/ffd3dcda-a4e1-4d1d-bb7d-eb15de527549)
