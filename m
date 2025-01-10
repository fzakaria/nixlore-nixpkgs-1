From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sid: init at 1.1.0
Date: Fri, 10 Jan 2025 19:51:20 +0000
Message-ID: <372081.r2543588262@nixpkgs.nixlore.dev>
In-Reply-To: <372081@nixpkgs.nixlore.dev>
References: <372081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372081#pullrequestreview-2543588262
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works in Ardour now, but in carla, I get an error.
```
carla-single vst3  results/socalabs-sid-x86_64-linux/lib/vst3/SID.vst3/
['/nix/store/las65hr15vcnd6l2bnywg1ribhd2ady1-carla-2.5.9/lib/carla/carla-bridge-native', 'vst3', 'results/socalabs-sid-x86_64-linux/lib/vst3/SID.vst3/', '(none)', '0']
libjack.so.0 loaded successfully!
JUCE Assertion failure in juce_VST3PluginFormat.cpp:999
JUCE Assertion failure in juce_VST3PluginFormat.cpp:3802
[carla] Plugin failed to load, error was:
Failed to get plugin description
```

The standalone works as expected.

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
