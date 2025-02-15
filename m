From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envision is missing packages
Date: Sat, 15 Feb 2025 02:40:40 +0000
Message-ID: <358664.c2660654180@nixpkgs.nixlore.dev>
In-Reply-To: <358664@nixpkgs.nixlore.dev>
References: <358664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358664#issuecomment-2660654180
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im also running into lots of annoying issues.

Currently i cant build the default lighthouse profile since it complains about mesa-common-dev missing, i can avoid that popup with "--skip-dependency-check", but even then i run into lots of issues.

I can now build the profile, but when using the steamvr calibrate option, it tries to run lsusb, which is not part of the dependencies of the package, so unless i put usbutils in a nix-shell with it, it wont be able to even do the calibration. 
And with that workaround in place as well, i can try to start the actual software for VR (Monado), but that fails with "error while loading shared libraries: librealsense2.so.2.56: cannot open shared object file: No such file or directory"

Happy to make a seperate issue for this if it would be more appropriate. All i know is that envision for my setup isnt usable at all atm, and that waiting for a cli interface to be made will take a long time. SteamVR is also just broken for me once again, so i was hoping to use monado via envision as a plan b, so rn there is no way to use VR.
If the issue is that you dont want to manually test for all cases and see if everything is installed all the time, im happy to take that tedious process (at least for the lighthouse profile) into my own hands until automatic tests are possible.
