From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] decent-sampler: init at 1.9.4
Date: Wed, 13 Dec 2023 11:05:02 +0000
Message-ID: <273059.c1853708190@nixpkgs.nixlore.dev>
In-Reply-To: <273059@nixpkgs.nixlore.dev>
References: <273059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273059#issuecomment-1853708190
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but a random questions: why do you use buildFHSEnv instead of autopatchelfhook? We usually try to avoid BuildFHS as it creates a sandbox that makes integration with other softwares more complicated, espetially when dealing with VST plugins, and in 90% of cases autopatchelfhook does a good enough job.
