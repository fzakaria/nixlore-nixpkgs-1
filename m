From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules/firefly-iii: dormant cache prevents updating
Date: Thu, 19 Dec 2024 18:54:09 +0000
Message-ID: <346864.c2555558459@nixpkgs.nixlore.dev>
In-Reply-To: <346864@nixpkgs.nixlore.dev>
References: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864#issuecomment-2555558459
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaiyadev If possible, with the dataDir you used to have, could you show me the contents of `/etc/tmpfiles.d/10-firefly-iii.conf` within the container? When I run the firefly-iii tests with the same dataDir as in your config the test runs perfectly and the directory is also created properly.
