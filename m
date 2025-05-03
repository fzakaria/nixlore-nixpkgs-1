From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mne: 1.9.0 -> 1.9.0-unstable-2025-05-01, unbreak
Date: Sat, 03 May 2025 22:21:33 +0000
Message-ID: <403725.c2848834616@nixpkgs.nixlore.dev>
In-Reply-To: <403725@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725#issuecomment-2848834616
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.12 fails on:
```
mne> =================================== FAILURES ===================================
mne> __________________________ test_fine_cal_systems[kit] __________________________
mne> mne/preprocessing/tests/test_fine_cal.py:285: in test_fine_cal_systems
mne>     _assert_shielding(raw_sss_cal, raw, *sfs[2:4])
mne> E   AssertionError: Shielding factor not 2.100 <= 2.847 < 2.800
mne> E   assert np.float64(2.8468132435552294) < 2.8
```
