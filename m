From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunapnr: init at 0.1.6
Date: Fri, 28 Jun 2024 13:36:49 +0000
Message-ID: <323156.r2148031338@nixpkgs.nixlore.dev>
In-Reply-To: <323156@nixpkgs.nixlore.dev>
References: <323156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323156#pullrequestreview-2148031338
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for LunaPnR still fails due to a missing `tools/doctool`, which should be available according to [this line](https://github.com/asicsforthemasses/LunaPnR/blob/v0.1.6/tools/CMakeLists.txt#L7); but that's not the case. Tracking this upstream at https://github.com/asicsforthemasses/LunaPnR/issues/7

OpenSTA builds just fine and the binary works.
