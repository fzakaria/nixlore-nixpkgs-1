From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 5.0.6 -> 5.0.7
Date: Fri, 02 May 2025 09:08:12 +0000
Message-ID: <402993.c2846728944@nixpkgs.nixlore.dev>
In-Reply-To: <402993@nixpkgs.nixlore.dev>
References: <402993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402993#issuecomment-2846728944
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ofborg timed-out on Darwin, so I tested locally and there are a few test failure in `mpi4py`, and indeed it is stuck for me too:
> 
> ```
> ython3.12-mpi4py> test/test_spawn.py FFFFFFFFFFFFFFFF.FFFFFF.FFFFFF.FFFFFF.FFFFFF          [ 74%]
> python3.12-mpi4py> test/test_status.py ..........                                           [ 74%]
> python3.12-mpi4py> test/test_subclass.py .......................................            [ 76%]
> python3.12-mpi4py> test/test_threads.py ...                                                 [ 76%]
> python3.12-mpi4py> test/test_toplevel.py .......                                            [ 77%]
> python3.12-mpi4py> test/test_ulfm.py ................ssssssss                               [ 78%]
> python3.12-mpi4py> test/test_util_dtlib.py .........s.........ss...                         [ 79%]
> python3.12-mpi4py> test/test_util_pkl5.py s.s..s.ss................s.....s.s..s.ss......... [ 81%]
> python3.12-mpi4py> .......s.....s.s..s.ss...........s.....s.....s.s..s.ss...........s.....s [ 84%]
> python3.12-mpi4py> .....                                                                    [ 84%]
> ```

This is still the same problem we had in the last attempt to update openmpi (i.e. one of the spawn tests just hangs)?
