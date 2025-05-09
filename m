From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Fri, 09 May 2025 13:54:35 +0000
Message-ID: <371737.c2866646546@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2866646546
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> = 315 passed, 1 skipped, 80 deselected, 2 xfailed, 41 warnings in 119.57s (0:01:59) =

```
=============================== warnings summary ===============================
test/widget/test_alsawidget.py:239
  /build/source/test/widget/test_alsawidget.py:239: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=5)

test/widget/test_githubnotifications.py:147
  /build/source/test/widget/test_githubnotifications.py:147: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=5)

test/widget/test_githubnotifications.py:182
  /build/source/test/widget/test_githubnotifications.py:182: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=5)

test/widget/test_image.py:124
  /build/source/test/widget/test_image.py:124: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=5)

test/widget/test_image.py:134
  /build/source/test/widget/test_image.py:134: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=5)

test/widget/test_mpris2.py:59
  /build/source/test/widget/test_mpris2.py:59: PytestCollectionWarning: cannot collect test class 'TestPlayer' because it has a __init__ constructor (from: test/widget/test_mpris2.py)
    class TestPlayer(ServiceInterface):

test/widget/test_mpris2.py:65
  /build/source/test/widget/test_mpris2.py:65: PytestCollectionWarning: cannot collect test class 'TestPlayerControls' because it has a __init__ constructor (from: test/widget/test_mpris2.py)
    class TestPlayerControls(ServiceInterface):

test/widget/test_analogueclock.py: 2 warnings
test/widget/test_currentlayouticon.py: 1 warning
test/widget/test_githubnotifications.py: 5 warnings
test/widget/test_groupbox2.py: 13 warnings
test/widget/test_image.py: 3 warnings
test/widget/test_init_configure.py: 5 warnings
test/widget/test_syncthing.py: 2 warnings
test/widget/test_tooltip.py: 3 warnings
  /nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=489) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
= 315 passed, 1 skipped, 80 deselected, 2 xfailed, 41 warnings in 119.57s (0:01:59) =

```
