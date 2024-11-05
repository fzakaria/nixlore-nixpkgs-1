From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libpcap: disable condition on PRIVATE to expose symbol; mullvad: fix darwin build
Date: Tue, 05 Nov 2024 01:07:35 +0000
Message-ID: <352747.c2456013539@nixpkgs.nixlore.dev>
In-Reply-To: <352747@nixpkgs.nixlore.dev>
References: <352747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352747#issuecomment-2456013539
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this work “natively”? i.e. how is the Mullvad software getting these symbols without defining `PRIVATE` (which AIUI breaks the build in other ways?)
