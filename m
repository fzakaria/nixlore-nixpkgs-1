From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libpcap: disable condition on PRIVATE to expose symbol; mullvad: fix darwin build
Date: Tue, 05 Nov 2024 14:04:02 +0000
Message-ID: <352747.c2457265714@nixpkgs.nixlore.dev>
In-Reply-To: <352747@nixpkgs.nixlore.dev>
References: <352747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352747#issuecomment-2457265714
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m curious too. Maybe Apple changed the export status in the release we’re using?

Instead of modifying the installed header, I’d like to only do it for the build to march (presumably) the system library.
