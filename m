From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Mon, 27 Oct 2025 22:03:07 +0000
Message-ID: <411943.c3453498163@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3453498163
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No issues for me. Looking at the logs I see that you're on 25.11 while I'm still using 25.05.

More likely the issue is in the `dcvclient` as you're getting the error `Unable to send connection parameters to dcv viewer`. What does the `WSP/viewer.log` in the same directory show?
