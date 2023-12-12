From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.waste_collection_schedule: init at 1.44.0
Date: Tue, 12 Dec 2023 06:43:58 +0000
Message-ID: <273717.c1851394036@nixpkgs.nixlore.dev>
In-Reply-To: <273717@nixpkgs.nixlore.dev>
References: <273717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273717#issuecomment-1851394036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a dependency of the `home-assistant-custom-component.waste_collection_schedule` package that I currently have [in a branch](https://github.com/JamieMagee/nixpkgs/commit/7d94687da1fb3fda550cb92c80a04c659f1dbbfc). Though that package is also blocked on an issues upstream: [mampfes/hacs_waste_collection_schedule#1515](https://github.com/mampfes/hacs_waste_collection_schedule/pull/1515)

I think you should include that package in this PR. That makes it easier to test. You can use `fetchpatch` to apply the required changes.
