From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix more permissions errors
Date: Fri, 25 Oct 2024 16:52:30 +0000
Message-ID: <351225.c2438324321@nixpkgs.nixlore.dev>
In-Reply-To: <351225@nixpkgs.nixlore.dev>
References: <351225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351225#issuecomment-2438324321
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to worry about ACLs being available on the filesystem?  I only see one existing call to `setfacl` in nixos/.
