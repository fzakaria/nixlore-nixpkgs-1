From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: init at 2.0.7
Date: Tue, 04 Jun 2024 22:46:58 +0000
Message-ID: <311927.c2148533207@nixpkgs.nixlore.dev>
In-Reply-To: <311927@nixpkgs.nixlore.dev>
References: <311927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311927#issuecomment-2148533207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Scrolling through albums/artists/titles is super slow, could be related to file permissions :thinking: 
  - ```
    ERROR (MainThread) [music_assistant.helpers.process] Detected that you are running the (docker) container without permissive access rights. This will impact performance !
    ```
- They have no browser playback :(
  - The companion app can be a playback target
