From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Tue, 01 Oct 2024 06:37:05 +0000
Message-ID: <339197.c2384917624@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2384917624
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I checked this. I think the issues stems from [here](https://github.com/nextflow-io/nextflow/blob/7c4538159dc7635f5c9bf3f0318f5dbdd0b7642f/packing.gradle#L30) in combination with this [copy operation](https://github.com/nextflow-io/nextflow/blob/7c4538159dc7635f5c9bf3f0318f5dbdd0b7642f/packing.gradle#L97). I wonder why this is not a problem on Linux. Maybe the gradle build is different. I just pushed a fix but forgot to compile it locally first. I am doing this right now. At least, I can check on Linux that it still works. Fingers crossed then for the x86_64-darwin build.
