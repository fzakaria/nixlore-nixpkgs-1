From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.qiskit-terra: fix cargo deps hash
Date: Wed, 22 Nov 2023 14:09:07 +0000
Message-ID: <269188.c1822843631@nixpkgs.nixlore.dev>
In-Reply-To: <269188@nixpkgs.nixlore.dev>
References: <269188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269188#issuecomment-1822843631
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

16 minutes in :tired_face: 

```
qiskit-terra> ============================= test session starts ==============================
qiskit-terra> platform linux -- Python 3.10.13, pytest-7.4.3, pluggy-1.3.0
qiskit-terra> rootdir: /nix/store/safwl7zzf7gcajivg1jgwclza9n93f2v-python3.10-qiskit-terra-0.25.1/lib/python3.10/site-packages
qiskit-terra> plugins: hypothesis-6.84.3
qiskit-terra> collected 21730 items / 433 deselected / 21297 selected                        
qiskit-terra> 
qiskit-terra> test/python/test_examples.py s                                           [  0%]
qiskit-terra> test/python/test_qasm_parser.py .......                                  [  0%]
qiskit-terra> test/python/test_user_config.py .............                            [  0%]
qiskit-terra> test/python/test_util.py ..                                              [  0%]
qiskit-terra> test/python/test_version.py .                                            [  0%]
qiskit-terra> test/python/algorithms/test_amplitude_estimators.py .................... [  0%]
qiskit-terra> ........................................                                 [  0%]
qiskit-terra> test/python/algorithms/test_aux_ops_evaluator.py ....                    [  0%]
qiskit-terra> test/python/algorithms/test_backendv1.py s..                             [  0%]
qiskit-terra> test/python/algorithms/test_backendv2.py ..                              [  0%]
qiskit-terra> test/python/algorithms/test_entangler_map.py ...                         [  0%]
qiskit-terra> test/python/algorithms/test_grover.py .................................. [  0%]
qiskit-terra> ................................                                         [  0%]
qiskit-terra> test/python/algorithms/test_measure_error_mitigation.py ssssssssssssss   [  0%]
qiskit-terra> test/python/algorithms/test_numpy_eigen_solver.py ............           [  0%]
qiskit-terra> test/python/algorithms/test_numpy_minimum_eigen_solver.py ..........     [  0%]
qiskit-terra> test/python/algorithms/test_observables_evaluator.py ........            [  0%]
qiskit-terra> test/python/algorithms/test_phase_estimator.py ......................... [  1%]
qiskit-terra> ............................                                             [  1%]
qiskit-terra> test/python/algorithms/test_qaoa.py ...................                  [  1%]
qiskit-terra> test/python/algorithms/test_skip_qobj_validation.py .s.                  [  1%]
qiskit-terra> test/python/algorithms/test_validation.py ....                           [  1%]
qiskit-terra> test/python/algorithms/test_vqd.py s.....s..s.......sss                  [  1%]
qiskit-terra> test/python/algorithms/test_vqe.py .s..........s...........ssssssss      [  1%]
qiskit-terra> test/python/algorithms/eigensolvers/test_numpy_eigensolver.py .......... [  1%]
qiskit-terra> ................                                                         [  1%]
qiskit-terra> test/python/algorithms/eigensolvers/test_vqd.py ........................ [  1%]
```
