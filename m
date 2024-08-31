From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Sat, 31 Aug 2024 18:38:41 +0000
Message-ID: <312452.c2323010615@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2323010615
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Masking the service would prevent it from starting yes, so no error would occur. 

Though I can confirm that boot time has been reduced significantly by this change. Thanks
