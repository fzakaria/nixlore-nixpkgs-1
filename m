From: "GrumpyMeow" <GrumpyMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kea doesn't provide the client an IP if networkd is enabled
Date: Tue, 06 Aug 2024 11:15:53 +0000
Message-ID: <331630.c2271040816@nixpkgs.nixlore.dev>
In-Reply-To: <331630@nixpkgs.nixlore.dev>
References: <331630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331630#issuecomment-2271040816
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IP# in the range of 169.254.* are a fallback. This indicates that the client-machine was unable to retrieve an IP# from a DHCP-server. You might need to configure the dhcp-server to use on the client-machine.
