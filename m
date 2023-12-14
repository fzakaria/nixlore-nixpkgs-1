From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Thu, 14 Dec 2023 12:36:51 +0000
Message-ID: <273641.c1855774661@nixpkgs.nixlore.dev>
In-Reply-To: <273641@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#issuecomment-1855774661
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could do a thing other packages do: versioning in the package name. By this, I mean something like simulide_0_4_15, simulide_1_0_0 and simulide_1_1_0 are all in nixpkgs (simulide being an alias for the latest stable version), with a generic builder, like what I have done here. And all we'd need to do is update the versionTable when there's a new release (like -SR1 to -SR2)

Indeed this is the preferred idea. [Here](https://i.ckie.dev/Zu4IQzD.txt) you can find a list of examples on how to do it. But yeah, rather create a separate PR. Just commit the version that works for you both right now.
