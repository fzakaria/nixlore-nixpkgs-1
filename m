From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] airwin2rack: init at 2.13.0
Date: Wed, 08 Jan 2025 10:00:27 +0000
Message-ID: <371759.c2577265937@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759#issuecomment-2577265937
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a ton for this package, I've had my eye on it for a while now!
> 
> --------- Report for 'x86_64-linux' ---------
> 1 package built:
> airwin2rack
> 
> The standalone works, the vst3 works in Ardour, but not in carla.
> ```shell
> carla-single vst3 ~/.cache/nixpkgs-review/pr-371759-3/./results/airwin2rack-x86_64-linux/lib/vst3/Airwindows\ Consolidated.vst3/
> ```
> Gives me:
> ```
> ['/nix/store/las65hr15vcnd6l2bnywg1ribhd2ady1-carla-2.5.9/lib/carla/carla-bridge-native', 'vst3', '/home/bart/.cache/nixpkgs-review/pr-371759-3/./results/airwin2rack-x86_64-linux/lib/vst3/Airwindows Consolidated.vst3/', '(none)', '0']
> libjack.so.0 loaded successfully!
> JUCE Assertion failure in juce_VST3PluginFormat.cpp:999
> JUCE Assertion failure in juce_VST3PluginFormat.cpp:3802
> [carla] Plugin failed to load, error was:
> Failed to get plugin description
> ```
> 
> Would be nice to get fixed, but I think this package is a great addition as is.

I'll dig around the source code, see what those assertions are and if I can fix them.

If I get it working I'll tag you for another review.

Btw: do you mind reviewing my other PRs? (I'm planning to package many more FOSS audio plugins) I currently have an open PR for airwindows (the vst version) and socalabs-sid.
