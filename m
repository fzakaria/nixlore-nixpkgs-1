From: "OEvgeny" <OEvgeny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Wed, 06 Mar 2024 18:06:28 +0000
Message-ID: <284085.c1981496222@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-1981496222
X-GitHub-Login: OEvgeny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the packaged version from CLI and it provides the following errors:
```
[13736:13736:0306/100202.603029:ERROR:policy_logger.cc(156)] :components/enterprise/browser/controller/chrome_browser_cloud_management_controller.cc(161) Cloud management controller initialization aborted as CBCM is not enabled. Please use the `--enable-chrome-browser-cloud-management` command line flag to enable it if you are not using the official Google Chrome build.
[0306/100202.828103:ERROR:process_memory_range.cc(75)] read out of range
[13736:13736:0306/100203.935720:ERROR:gpu_process_host.cc(992)] GPU process exited unexpectedly: exit_code=139
[0306/100204.137153:ERROR:process_memory_range.cc(75)] read out of range
[13736:13736:0306/100205.019478:ERROR:gpu_process_host.cc(992)] GPU process exited unexpectedly: exit_code=139
[0306/100205.212056:ERROR:process_memory_range.cc(75)] read out of range
[13736:13736:0306/100206.079610:ERROR:gpu_process_host.cc(992)] GPU process exited unexpectedly: exit_code=139
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
```
My best guess is that the Mesa driver mismatch might be the reason why GPU acceleration doesn't work
