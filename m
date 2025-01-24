From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Fri, 24 Jan 2025 18:04:58 +0000
Message-ID: <312452.c2613106836@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2613106836
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd.services.systemd-vconsole-setup.unitConfig.After="local-fs.target";

I think that's a reasonable modification. CC @ElvishJerricco what do you think?
