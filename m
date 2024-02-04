From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add avisynth support
Date: Sun, 04 Feb 2024 12:51:53 +0000
Message-ID: <286255.r1861419304@nixpkgs.nixlore.dev>
In-Reply-To: <286255@nixpkgs.nixlore.dev>
References: <286255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286255#pullrequestreview-1861419304
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

**Considering** that 
- avisynthplus is a new package
  - therefore it does not causes mass rebuilds
    - therefore, reviewing it in isolation is easier and cheaper 
      - especially for cheaper machines (like mine)
    - therefore it can be sent to master branch
      - making it readily available to be Hydra-cached

- ffmpeg causes massive rebuilds

**Split** the ffmpeg patch in a separate pull request.
