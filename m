From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] golden-cheetah: 3.7-DEV2408 -> 3.7-DEV2412
Date: Sun, 22 Dec 2024 15:02:09 +0000
Message-ID: <367387.c2558484855@nixpkgs.nixlore.dev>
In-Reply-To: <367387@nixpkgs.nixlore.dev>
References: <367387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367387#issuecomment-2558484855
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drafted because currently failing to build
```
golden-cheetah> Gui/Pages.cpp: In member function 'void ProcessorPage::processorSelected(QTreeWidgetItem*)':
golden-cheetah> Gui/Pages.cpp:2713:17: error: 'actionButtons' was not declared in this scope; did you mean 'ActionButtonBox'?
golden-cheetah>  2713 |             if (actionButtons != nullptr) {
golden-cheetah>       |                 ^~~~~~~~~~~~~
golden-cheetah>       |                 ActionButtonBox
```
