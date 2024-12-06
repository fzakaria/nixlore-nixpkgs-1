From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdrplay: disable telemetry
Date: Fri, 06 Dec 2024 10:36:13 +0000
Message-ID: <346704.c2522780203@nixpkgs.nixlore.dev>
In-Reply-To: <346704@nixpkgs.nixlore.dev>
References: <346704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346704#issuecomment-2522780203
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author claims:
> The SDRPlay API server does not need an internet connection to work, so another solution would be to run the service in a separate network namespace. However, I have not researched whether that would block access from the client library to the service. RFC.

However, we do need to consider that this change will block the domain system-wide.
