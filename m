From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Joplin-Desktop_2.14.17_=E2=86=92_3.0.14?=
Date: Mon, 11 Nov 2024 06:38:30 +0000
Message-ID: <341977.c2467354560@nixpkgs.nixlore.dev>
In-Reply-To: <341977@nixpkgs.nixlore.dev>
References: <341977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341977#issuecomment-2467354560
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think the update to Joplin 3.x will not be backported (it is a breaking change). In the meantime you can switch to the unstable channel or wait for NixOS 24.11.
> 
> Do you mind elaborating on why it's a breaking change?

It looks like Version 3.x will only synchronize with 3.x servers. Therefore it will break anyone running a 2.x server.
