From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relive: init at 1.0.4687
Date: Sun, 24 Nov 2024 22:46:45 +0000
Message-ID: <299343.r2456822303@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343#pullrequestreview-2456822303
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Couple of new items:
* Please run through nixfmt
* the `relive-ao` and `relive-ae` scripts need some `substituteInPlace` functions
* Fix the desktop files [[1](https://github.com/AliveTeam/alive_reversing/blob/master/assets/relive-ao.desktop) [2](https://github.com/AliveTeam/alive_reversing/blob/master/assets/relive-ao.desktop)] and will need a new Path section. Currently does this when launched:

![image](https://github.com/user-attachments/assets/de40586a-8b05-483f-9c3e-bfdafbfdb22d)
