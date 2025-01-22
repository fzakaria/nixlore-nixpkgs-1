From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Wed, 22 Jan 2025 05:44:16 +0000
Message-ID: <373931.c2606347787@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2606347787
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> switch to `upholdBy` instead of `bindsTo`

But is it possible? As far as I read the systemd documentation, it states that 
```
Note: WantedBy=, RequiredBy=, and UpheldBy= are used in the
       [Install] section to create symlinks in .wants/, .requires/, and
       .upholds/ directories. They cannot be used directly as a unit
       configuration setting.
```
