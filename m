From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sid: init at 1.1.0
Date: Fri, 10 Jan 2025 20:00:13 +0000
Message-ID: <372081.c2583897827@nixpkgs.nixlore.dev>
In-Reply-To: <372081@nixpkgs.nixlore.dev>
References: <372081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372081#issuecomment-2583897827
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works in Ardour now, but in carla, I get an error.
> 
> ```
> carla-single vst3  results/socalabs-sid-x86_64-linux/lib/vst3/SID.vst3/
> ['/nix/store/las65hr15vcnd6l2bnywg1ribhd2ady1-carla-2.5.9/lib/carla/carla-bridge-native', 'vst3', 'results/socalabs-sid-x86_64-linux/lib/vst3/SID.vst3/', '(none)', '0']
> libjack.so.0 loaded successfully!
> JUCE Assertion failure in juce_VST3PluginFormat.cpp:999
> JUCE Assertion failure in juce_VST3PluginFormat.cpp:3802
> [carla] Plugin failed to load, error was:
> Failed to get plugin description
> ```
> 
> The standalone works as expected.

![image](https://github.com/user-attachments/assets/45da143a-6fdd-4d4f-9524-9174f59a414a)

I can not reproduce this issue.
