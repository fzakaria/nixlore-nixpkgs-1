From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Sun, 03 Mar 2024 17:18:15 +0000
Message-ID: <278126.c1975234910@nixpkgs.nixlore.dev>
In-Reply-To: <278126@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#issuecomment-1975234910
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avahi service files are for static registrations. WiVRn registers at run-time so it doesn't provide a registration.

`firewalld/services/wivrn.xml` is for firewalld so that it adds an entry in the GUI. If you don't use firewalld you don't need it.
