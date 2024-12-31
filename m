From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Tue, 31 Dec 2024 17:47:43 +0000
Message-ID: <369574.r2526625297@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#pullrequestreview-2526625297
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice work! Here are my overall observations:

* I think the ui module should be consolidated into the existing `gpu-screen-recorder` module instead of being a separate one. For instance `programs.gpu-screen-recorder.ui.enable = true;`
* ~The service should be started by default with the `ui.enable` option set to true, but allow to be disabled.~
* ~Maybe allow for the notification to be disabled. Not sure why people would do that, but you never know.~
* Agreed that the package should be moved to `by-name`.
