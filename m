From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Fri, 21 Feb 2025 13:42:27 +0000
Message-ID: <379095.c2674586937@nixpkgs.nixlore.dev>
In-Reply-To: <379095@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#issuecomment-2674586937
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SIGSEGV when entering conference. No idea about how to fix it :(

```
➜ wemeet
wemeet:WemeetSatrt
Failed to create variant from json2025-02-21 13:40:27|140398834551744|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:864189232
2025-02-21 13:40:27|140398834551744|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2025-02-21 13:40:27|140398834551744|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2025-02-21 13:40:27|140398834551744|XNNReg|xnnlayerreg.cpp:866||layer map inited
2025-02-21 13:40:27|140398834551744|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:864190144
2025-02-21 13:40:27|140398834551744|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2025-02-21 13:40:27|140398834551744|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2025-02-21 13:40:27|140398834551744|XNNReg|xnnlayerreg.cpp:866||layer map inited
2025-02-21 13:40:27|140398834551744|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:864602784
2025-02-21 13:40:27|140398834551744|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2025-02-21 13:40:27|140398834551744|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
Call
MicButtonQTView::OnViewStatefulChanged():btn_title:选择音频
MicButtonQTView::OnViewStatefulChanged():btn_title:选择音频
MicButtonQTView::OnViewStatefulChanged():btn_title:选择音 频
MicButtonQTView::OnViewStatefulChanged():btn_title:选择音 频
MicButtonQTView::OnViewStatefulChanged():btn_title:选择音 频
MicButtonQTView::OnViewStatefulChanged():btn_title:解除静 音
fish: Job 1, 'wemeet' terminated by signal SIGSEGV (Address boundary error)
```
