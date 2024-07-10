From: "deividaspetraitis" <deividaspetraitis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synology-drive-client: error while loading shared libraries: libxcb.so.1
Date: Wed, 10 Jul 2024 12:10:39 +0000
Message-ID: <324055.c2220348640@nixpkgs.nixlore.dev>
In-Reply-To: <324055@nixpkgs.nixlore.dev>
References: <324055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324055#issuecomment-2220348640
X-GitHub-Login: deividaspetraitis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `.SynologyDrive` in home directory fixed issue and allowed to start application. Note that previous app settings were lost by doing so.
