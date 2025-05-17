From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 17 May 2025 09:29:26 +0000
Message-ID: <406725.c2888250014@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2888250014
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NordVPN package build fails because [these changes](https://github.com/NixOS/nixpkgs/pull/406725/commits/c46d8df628fc742ca6d50419635a2fc1e2f5f508) have not been merged into master. Updated `checkPhase` to skip network-dependent tests (`TestTransports`, `TestH1Transport_RoundTrip`) due to sandbox restrictions.

Thanks again for the review!

![2025-05-17-122009_hyprshot](https://github.com/user-attachments/assets/c891b146-539f-4ad0-b932-8af345dba95f)
