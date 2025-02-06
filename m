From: "mrshmllow" <mrshmllow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sonarr
Date: Thu, 06 Feb 2025 23:55:31 +0000
Message-ID: <360592.c2641376964@nixpkgs.nixlore.dev>
In-Reply-To: <360592@nixpkgs.nixlore.dev>
References: <360592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360592#issuecomment-2641376964
X-GitHub-Login: mrshmllow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse

nixpkgs @ 799ba5bffed04ced7067a91798353d360788b30d
```
...
should_not_be_valid_if_child_of_windows_folder: windows specific test
23:03:39.7 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder --- 
23:03:39.7 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder --- 

23:03:39.7 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder --- 
23:03:39.7 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder --- 

should_not_be_valid_if_set_to_windows_folder: windows specific test
  Passed should_throw_if_script_is_not_set [123 ms]
  Passed should_throw_if_script_is_null [123 ms]
  Passed should_throw_if_script_path_does_not_exist [119 ms]
  Passed should_not_be_valid_if_child_of_bin_folder [158 ms]
  Skipped should_not_be_valid_if_child_of_windows_folder [40 ms]
  Passed should_not_be_valid_if_set_to_bin_folder [32 ms]
  Skipped should_not_be_valid_if_set_to_windows_folder [26 ms]
  Passed equal_operand [25 ms]
  Passed equal_operand_false [4 ms]
  Passed greater_operand [6 ms]
  Passed Icomparer_greater_test(6,0,0) [10 ms]
  Passed Icomparer_greater_test(5,1,0) [< 1 ms]
  Passed Icomparer_greater_test(5,0,1) [< 1 ms]
  Passed Icomparer_lesser_test(4,5,5) [5 ms]
  Passed Icomparer_lesser_test(5,4,5) [< 1 ms]
  Passed Icomparer_lesser_test(5,5,4) [< 1 ms]
  Passed lesser_operand [7 ms]
  Passed not_equal_operand_false [6 ms]
  Passed not_equal_operand_true [4 ms]
NUnit Adapter 3.17.0.0: Test execution complete

Test Run Failed.
Total tests: 4616
     Passed: 4589
     Failed: 1
    Skipped: 26
 Total time: 31.5983 Minutes
```
I am compiling again with doCheck = false but it does take like an hour to build for aarch64
