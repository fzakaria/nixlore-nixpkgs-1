From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Fri, 14 Feb 2025 21:55:13 +0000
Message-ID: <376100.c2660344005@nixpkgs.nixlore.dev>
In-Reply-To: <376100@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#issuecomment-2660344005
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't plan to backport it. The extensions however will be a problem for unstable too because `4.{1,2}.x`-based extensions may not be compatible with all provided netbox versions anymore.

As an example, [netbox-topology-views](https://github.com/netbox-community/netbox-topology-views#versions) states their extensions is not always compatible across minor versions and actively discourages against updating the extension, if you don't also bump the netbox version. However, the extensions packages are not coupled to the netbox version, so a package could only either be compatible with `4.1.x` or `4.2.x`.
