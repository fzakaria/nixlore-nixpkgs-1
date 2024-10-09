From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Wed, 09 Oct 2024 11:17:54 +0000
Message-ID: <347450.c2402037674@nixpkgs.nixlore.dev>
In-Reply-To: <347450@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#issuecomment-2402037674
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update was pulled due to crashes.

Also it was marked as a pre-release, and the in-game update checker said an older version is the latest (or the release was already pulled when I checked it):
![image](https://github.com/user-attachments/assets/dfad777a-1968-4c1b-ad36-a16bbf21017c)

If this is intentional, we should adjust the update script to exclude pre-releases.
