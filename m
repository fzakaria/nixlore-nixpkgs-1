From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llef: init at unstable-2023-10-18
Date: Fri, 12 Jan 2024 19:39:43 +0000
Message-ID: <261840.c1889851248@nixpkgs.nixlore.dev>
In-Reply-To: <261840@nixpkgs.nixlore.dev>
References: <261840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261840#issuecomment-1889851248
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`debugserver` presumably isn’t built because it requires code-signing. See https://github.com/NixOS/nixpkgs/issues/18420. 

`lldb` in nixpkgs due to https://github.com/NixOS/nixpkgs/issues/252838, though I don’t know if it’s related to `debugserver` issue.
